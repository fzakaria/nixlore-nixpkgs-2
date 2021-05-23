From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phosh does not start g-s-d
Date: Sun, 23 May 2021 21:26:42 +0000
Message-ID: <123735.c846626753@nixpkgs.nixlore.dev>
In-Reply-To: <123735@nixpkgs.nixlore.dev>
References: <123735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123735#issuecomment-846626753
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I gave it a try and systemd session management seems to be working. There are two patches to be upstreamed (waiting for Purism to approve my account creation), and I'm not entirely sure what is the correct way to start phoc (currently it sits outside the session). My branch is [here](https://github.com/zhaofengli/nixpkgs/commits/phosh-systemd), and it can be tested with the following configurations:

```nix
{
  systemd.services.phosh-autostart = {
    wantedBy = [ "graphical.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.phosh}/bin/phosh";
      User = 1000;
      PAMName = "login";
      WorkingDirectory = "~";

      TTYPath = "/dev/tty7";
      TTYReset = "yes";
      TTYVHangup = "yes";
      TTYVTDisallocate = "yes";

      StandardInput = "tty-fail";
      StandardOutput = "journal";
      StandardError = "journal";

      UtmpIdentifier = "tty7";
      UtmpMode = "user";

      Restart = "always";
    };
  };
}
```

Edit: Patches submitted to upstream [here](https://source.puri.sm/Librem5/phosh/-/merge_requests/824).
