From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.24 -> 1.5.26
Date: Mon, 14 Mar 2022 13:16:29 +0000
Message-ID: <164105.c1066773040@nixpkgs.nixlore.dev>
In-Reply-To: <164105@nixpkgs.nixlore.dev>
References: <164105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164105#issuecomment-1066773040
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested ibus-libpinyin on GNOME VM on de41ff40daa68a7f59d81e40e2cfb7920e97de34, Chinese input works on gedit (gtk3) and qownnotes (qt5) but does not works on gnome-text-editor (gtk4)

I did not do things other than adding
```nix
i18n.inputMethod = {
  enabled = "ibus";
  ibus.engines = with pkgs.ibus-engines; [ libpinyin ];
};
```
And adding intelligent pinyin to input sources (gnome-control-center, see the first screenshot)

https://user-images.githubusercontent.com/20080233/158179206-e94153c5-d5a8-41e3-9218-3dedaf0a6806.png https://user-images.githubusercontent.com/20080233/158178564-401ac5f7-02be-4cca-97a9-505ae6f2c337.png

Maybe some [nixos modules](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/i18n/input-method/default.nix) also needs update, did not test yet.
