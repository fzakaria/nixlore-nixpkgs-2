From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EdgeDB
Date: Mon, 07 Aug 2023 12:26:58 +0000
Message-ID: <179635.c1667764435@nixpkgs.nixlore.dev>
In-Reply-To: <179635@nixpkgs.nixlore.dev>
References: <179635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179635#issuecomment-1667764435
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I wrapped edgedb in systemd service:
```nix
# ...
edgedb-server = pkgs.stdenv.mkDerivation {
  name = "edgedb-server";
  buildInputs = with pkgs; [stdenv.cc.cc python3];
  nativeBuildInputs = with pkgs; [zstd autoPatchelfHook];
  src = pkgs.fetchurl {
    url = "https://packages.edgedb.com/archive/x86_64-unknown-linux-gnu/edgedb-server-3.2+bb17a05.tar.zst";
    sha256 = "08kpz8f4pnjj6pwb2jxyhiavnrih19h4vdwhyn8i77b72gzx6q8r";
  };
  installPhase = ''
    ls -a .
    mkdir $out
    cp -r ./* $out
  '';
};
# ...
environment.systemPackages = [
  pkgs.edgedb
  pkgs.python3 # this is critical for edgedb
  edgedb-server
];
users.users.edgedb = {
  name = "edgedb";
  uid = 10702;
  group = "edgedb";
  description = "EdgeDB server user";
  packages = [pkgs.edgedb];
  isSystemUser = true;
};
users.groups.edgedb.gid = 10702;
system.activationScripts.myapp = ''
  mkdir -p /apps/myapp/edgedb
  chown -R edgedb:edgedb /apps/myapp/edgedb
'';
networking.firewall.allowedTCPPorts = [10703];
systemd.services."edgedb@myapp" = let 
  # user: edgedb, password: qwerty123
  bootstrap = pkgs.writeText "bootstrap.edgesql" ''
    ALTER ROLE edgedb SET password_hash := "SCRAM-SHA-256$4096:Xy/fCuizCDUDYuzlF3zWQA==$YI62Mv4twt38i6A33NDbwFKlrtRZjmj7JD53BANbe0A=:/vqbT8Tx8gpDDCgxNH+y1DtfdDlzMpoOuxOEqXhA9SU=";
  '';
in {
  after = ["syslog.target" "network.target"];
  wantedBy = ["default.target"];
  preStart = ''
    echo ${bootstrap}
    ${edgedb-server}/bin/edgedb-server \
    --data-dir /apps/myapp/edgedb --instance-name=myapp\
    --disable-dynamic-system-config \
    --bootstrap-only \
    --bootstrap-command-file=${bootstrap}
  '';
  script =  ''
    ${edgedb-server}/bin/edgedb-server \
      --data-dir /apps/myapp/edgedb --instance-name=myapp \
      --disable-dynamic-system-config --security=insecure_dev_mode \
      --emit-server-status=/apps/myapp/edgedb/status.json \
      --bind-address=0.0.0.0 --port=10703 \
      --admin-ui=enabled
  '';
  serviceConfig = {
    Type = "simple";
    User = "edgedb";
    Group = "edgedb";
    RuntimeDirectory = "edgedb@myapp"; # /run/user/id/edgedb@myapp
    WorkingDirectory = "/apps/myapp/edgedb";
  };
};
```
