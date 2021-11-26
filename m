From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_itk: init at 2.4.7-04
Date: Fri, 26 Nov 2021 12:26:02 +0000
Message-ID: <147015.c979942214@nixpkgs.nixlore.dev>
In-Reply-To: <147015@nixpkgs.nixlore.dev>
References: <147015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147015#issuecomment-979942214
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karantan

`PHP-FPM` is very tweakable. When both `PHP-FPM` and `httpd` are tuned properly they should have superior performance to `mod_php` - and in theory a better footprint. Again, when configured properly the security is going to be far superior to `mod_itk` as well.

I can understand how `mod_itk` would be a reasonable choice for legacy `cgi` stuff, but my hunch is with a bit of work you're going to be more secure and performant, with a comparable to better footprint, than you would be with `mod_itk`.

I think this is a good PR to continue with regardless... but if you want a hand with your setup I could take a look, offer some ideas, and possibly get you in better shape.

Obviously I don't know all the details so I could be wrong, but let me know if you want a second set of eyes.

@NorfairKing did you want to go ahead and modify the `httpd` module to add `mod_itk` support in the `mpm` option?
