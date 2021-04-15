From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Thu, 15 Apr 2021 11:52:25 +0000
Message-ID: <119443.rc614001110@nixpkgs.nixlore.dev>
In-Reply-To: <119443.rc613662002@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.rc613662002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r614001110
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/podgrab.nix b/nixos/modules/services/misc/podgrab.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.podgrab = {
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        mkdir -p /var/lib/podgrab/
> +        rm -f /var/lib/podgrab/{client,webassets}
> +        ln -s ${pkgs.podgrab}/share/{client,webassets} /var/lib/podgrab/

Sorry, I had confused what the `DATA` path represented.

I played around with this and was able to get it to work without symlinks. You should be able to do this:
```
systemd.services.podgrab = {
  environment = {
    DATA = "/var/lib/podgrab/data";
    CONFIG = "/var/lib/podgrab/config";
  };
  serviceConfig = {
    WorkingDirectory = "${pkgs.podgrab}/share";
    StateDirectory = [ "podgrab" "podgrab/config" "podgrab/data" ];
  };
};
```

Let me know if you have any issues.

![Screenshot_20210415_075154](https://user-images.githubusercontent.com/7755101/114864831-79a36d80-9dbf-11eb-9f40-9d46da8bfca6.png)
