From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ff2mpv: init at 4.0.0
Date: Thu, 05 May 2022 04:41:02 +0000
Message-ID: <166581.c1118153503@nixpkgs.nixlore.dev>
In-Reply-To: <166581@nixpkgs.nixlore.dev>
References: <166581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166581#issuecomment-1118153503
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can also do this directly with the Firefox wrapper in Nixpkgs:
> 
> ```nix
> programs.firefox.override {
>   extraNativeMessagingHosts = [ pkgs.ff2mpv ];
> }
> ```

Any ideas why it wouldn't work with home-manager's `programs.firefox`?

```nix
{
  programs.firefox = {
    package = (pkgs.firefox-bin.override {
      extraNativeMessagingHosts = [ pkgs.ff2mpv ];
    });
  };
}
```

Setting `home.file.".mozilla/native-messaging-hosts/ff2mpv.json"` seems to work.

EDIT: I think it's because I'm using `firefox-bin`.
