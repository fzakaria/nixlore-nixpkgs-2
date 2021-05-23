From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Sun, 23 May 2021 18:53:01 +0000
Message-ID: <124181.c846608051@nixpkgs.nixlore.dev>
In-Reply-To: <124181@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#issuecomment-846608051
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this working for my personal use, but it was for libsdrplay v2, and I never submitted it to nixpkgs (see https://github.com/lasandell/nixpkgs/commit/2696671c1c79633850a27dd174145886f17a87f0). We could have both as packages (libsdrplay2, libsdrplay3, soapsdrplay2, soapsdrplay3, etc) since they are architecturally different. Also because version 2 may still be needed for osmosdr / gqrx support which I got working in this throwaway commit: https://github.com/lasandell/nixpkgs/commit/6aa4915d08bb1db116761ae19ae48aba6497479b#diff-32e15e5b491dfc7cf46443c8531f05e0fe32f68a9b57f37694ce9187e8fe61c7

As far as the version, I think sometimes people use timestamps for versions without a tag such as 20210425 but I'm not sure of the best convention. I'm also not sure whether libsdrplay or sdrplay is the best name, here's Repology on what other distros are doing: https://repology.org/projects/?search=sdrplay. 

One problem with the  `lib.optionals config.allowUnfree [ soapysdrplay ]` approach is that it will cause soapysdrplay and the packages that depend on it to be built from source when someone has the `allowUnfree` flag set, so I don't think this is acceptable (Hydra won't build/cache anything with `unfree` or `unfreeRedistributable` licenses). If someone wants to use this package, we may need them to explicitly opt into it using an overlay. I do this in my nixos config as follows:

```
nixpkgs.overlays = [ (self: super: {
  soapysdr-with-plugins = super.soapysdr-with-plugins.override { extraPackages = with self; [ soapysdrplay ]; };
```

Those are my thoughts for now. I may try to test this out but probably won't have time until later this week.
