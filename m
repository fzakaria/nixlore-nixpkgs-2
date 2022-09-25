From: "happycorsair" <happycorsair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: util-linux: write utility is broken (no setgid enabled, bad group ownership)
Date: Sun, 25 Sep 2022 08:02:48 +0000
Message-ID: <192777.c1257142839@nixpkgs.nixlore.dev>
In-Reply-To: <192777@nixpkgs.nixlore.dev>
References: <192777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192777#issuecomment-1257142839
X-GitHub-Login: happycorsair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those who come across this problem can fix it by adding to `configuration.nix` this snippet:
```
security.wrappers.write = {
  group = "tty";
  owner = "root";
  setgid = true;
  source = "${pkgs.util-linux}/bin/write";
};
```
