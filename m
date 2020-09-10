From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to NixOS 20.09, some applications do not start when using linuxPackages_hardened, complaining about chrome-sandbox
Date: Thu, 10 Sep 2020 20:17:44 +0000
Message-ID: <97682.c690700346@nixpkgs.nixlore.dev>
In-Reply-To: <97682@nixpkgs.nixlore.dev>
References: <97682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97682#issuecomment-690700346
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it new in 20.09?

I don't think so.  I've been using it since 2017: <https://github.com/8573/nixos-config/commit/3694d1b264ef9c7311bf5783d213078cca6a3511>.

> Setting
>
> ```nix
> { # ...
>   security.chromiumSuidSandbox.enable = true;
> }
> ```
>
> resolves the problem for `chromium` but not for any of the others.

Yes, unfortunately it seems that each Electron application needs a new NixOS module option to make its wrapped Chromium's SUID sandbox work.

I'm afraid I'm not knowledgeable as to what might have changed that would have changed whether you would need to set this manually.  I had thought that it might have been that you had `security.chromiumSuidSandbox` enabled but something had broken it, but `nixos-option` shows that's not the case.

Edit:  I suggest putting a comma between "start" and "complaining" in the issue title. :-)

---

cc @jonringer as release manager
