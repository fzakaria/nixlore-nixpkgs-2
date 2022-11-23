From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 8.1601 -> 9.2-20220928
Date: Wed, 23 Nov 2022 00:40:30 +0000
Message-ID: <201248.c1324406772@nixpkgs.nixlore.dev>
In-Reply-To: <201248@nixpkgs.nixlore.dev>
References: <201248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201248#issuecomment-1324406772
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we just remove those very outdated and insecure libraries [openssl, curl]? Also with current laws such things must be opt-in rather than opt-out.

The problem is that the libs are statically linked into the binary. I only noticed it because the binary is surprisingly large (2.1 MB). I don't know of a way to remove statically linked libraries from an ELF file.
* As we know the exact *.a file from openssl Kyocera used, we could `nop` out everything. curl seems manually compiled ("-DEV" version string), so we don't know the linked *.a file.
* We could binary-patch the `https://www.google-analytics.com/batch` URL to e.g. `http://localhost.invalid/` (and fill in the remainder with `\0`), so that it cannot upload the usage statistics, even if it was enabled.
* This does not reduce the attack surface due to a lot of dead code (there are probably many nice gadgets in curl and openssl).

Re. opt-in/out: it looks to me that Kyocera implemented it correctly, i.e. the upload must be enabled in the config file and this parameter is also asked for every time the GUI is launched. Now, if a user doesn't use the GUI, s/he never gets asked to opt-in to Google Analytics and the config is never enabled.



> > * What should be the default paper size?
> >   `region = "Global"` (a misnomer) is Letter, while `region = "EU"` (also a misnomer) is A4. (This can be seen when diffing the 2 .deb files, which are exactly the same but the default page size in the PPD files)
> 
> I am biased and would choose A4 which also sometimes happens when your display language is German but often the default is letter.

I am biased too, but I think A4 is more common. I changed the default to A4 ("EU").
