From: "sokai" <sokai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FR: oci-containers.nix should fetch latest version of a container when :latest tag is selected
Date: Sat, 06 Dec 2025 18:44:08 +0000
Message-ID: <172765.c3620892855@nixpkgs.nixlore.dev>
In-Reply-To: <172765@nixpkgs.nixlore.dev>
References: <172765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172765#issuecomment-3620892855
X-GitHub-Login: sokai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey everybody/@dinvlad!

FYI this minimal example works for me (since some time) …

```nix
  systemd = {
    services.podman-auto-update = {
      wants = [ "network-online.target" ];
      after = [ "network-online.target" ];
      serviceConfig = {
        Type = "oneshot";
        ExecStart = "${pkgs.podman}/bin/podman auto-update";
        ExecStartPost = "${pkgs.podman}/bin/podman image prune -f";
      };
    };
    timers.podman-auto-update = {
      wantedBy = [ "timers.target" ];
      timerConfig = {
        OnCalendar = "03:30";
        Persistent = true;
      };
    };
  };

 virtualisation.oci-containers.containers."$CONTAINERNAME" = {
    image = "$CONTAINERIMAGE:latest";
    labels = { "io.containers.autoupdate" = "registry"; };
    pull = "newer";
  };
```
sry for the late reply + best luck!
