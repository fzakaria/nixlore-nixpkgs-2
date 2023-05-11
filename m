From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Thu, 11 May 2023 16:26:03 +0000
Message-ID: <229770.c1544301231@nixpkgs.nixlore.dev>
In-Reply-To: <229770@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#issuecomment-1544301231
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hacker1024 I wasn't quite sure what you meant by:
> 
> > I'm not very sold on the hooks system here. Was there a specific reason for it? It seems to discourage granularity: I think any derivation that needs to build a Dart executable should do so in a dedicated derivation, so that modifications to either the Dart derivation or main derivation do not cause rebuilds of the other.
> 
> Isn't this helper only designed for building dart executables? There would still be a separate derivation for each executable, but it would just use this builder to help reduce the boilerplate.

Hooks are useful for allowing logic and environment setup scripts to be shared between derivations. If this is not required, there's not much point in using them (to my understanding). What is the use case here? Why would you need to use the features these hooks provide manually, rather than by using `buildDartApplication`?
