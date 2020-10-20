From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnuradio: rewrite
Date: Tue, 20 Oct 2020 17:04:24 +0000
Message-ID: <99685.c713006968@nixpkgs.nixlore.dev>
In-Reply-To: <99685@nixpkgs.nixlore.dev>
References: <99685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99685#issuecomment-713006968
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The top-level attribute: `gnuradio-with-packages` is gone now. I think it should be an alias pointing to gnuradio3_7.
> 
> * I tried `gnuradio3_7`: the source plugins `rtlsdr-source`, `osmosdr-source`, `limesdr-sink` are gone now. Shouldn't they be in there?
>   EDIT: i just noticed  `extraPackages` is still empty. Can you please add all the plugins?

Right. I added in the rewrite commit a `gnuradio-with-packages = gnuradio.override { extraPackages = [ .. ]; };`  with all current plugins available, in `aliases.nix`.

>     * We should not forget to put an entry in the release notes later.

I agree, added those as well, in a separate commit (with the upcoming `gnuradioPackagess` interface the release notes will need to be expanded even more).
