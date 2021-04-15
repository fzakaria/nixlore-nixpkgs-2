From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourse plugins: "ELOOP: Too many levels of symbolic links "
Date: Thu, 15 Apr 2021 23:35:11 +0000
Message-ID: <119584.c820803617@nixpkgs.nixlore.dev>
In-Reply-To: <119584@nixpkgs.nixlore.dev>
References: <119584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119584#issuecomment-820803617
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a missing newline in the Discourse prestart script

```
cp -r /nix/store/rpmy4093wvzy3vg0cccrh3mnaia6hp0r-discourse-2.6.3/share/discourse/plugins.dist/* /run/discourse/plugins/
ln -sf /nix/store/1faxwgpx6ax99a0idnwngajlf0wjzc40-source /run/discourse/plugins/ln -sf /nix/store/021mx28rzsw72ddp4abpl1fq4lrglzqc-source /run/discourse/plug
```

https://github.com/NixOS/nixpkgs/blob/936f450e3d80d9fe42ad4d825313e766e40919a1/nixos/modules/services/web-apps/discourse.nix#L705
