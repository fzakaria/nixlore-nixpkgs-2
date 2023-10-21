From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: ignore redundant fallbackToPassword (systemd-initrd)
Date: Sat, 21 Oct 2023 18:55:41 +0000
Message-ID: <195758.c1773894145@nixpkgs.nixlore.dev>
In-Reply-To: <195758@nixpkgs.nixlore.dev>
References: <195758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195758#issuecomment-1773894145
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens I'm saying that we currently don't implement `fallbackToPassword` in any way; we just always make it behave as though `fallbackToPassword = true`. *Implementing* the option would mean having correct behavior whether it was true or false. My suggestion was that we could use the `headless` crypttab option when `fallbackToPassword = false`. Whether the default should be the same in sd-initrd as in scripted initrd is another question, and I'm not sure.

Personally, I think the default for `fallbackToPassword` should be `true`, and I *don't* want this default to differ between sd-initrd and scripted initrd anymore. But that would mean changing the default for existing setups with scripted initrd, which is *maybe not the best idea*. I dunno.
