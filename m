From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor-with-extensions: add Java dependency
Date: Tue, 09 Aug 2022 20:53:34 +0000
Message-ID: <185816.c1209885867@nixpkgs.nixlore.dev>
In-Reply-To: <185816@nixpkgs.nixlore.dev>
References: <185816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185816#issuecomment-1209885867
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know it’s just the `asciidoctor-diagram` gem that needs Java, and I see now not just for ditaa but [PlantUML](https://github.com/asciidoctor/asciidoctor-diagram/tree/v2.2.3/deps/plantuml/lib/asciidoctor-diagram/plantuml) as well, which there was some discussion around in #77149.

I don’t feel strongly about it, but I think since there’s already a choice between lightweight and heavy AsciiDoc packages, as a user I’d expect this one to come with the full suite of dependencies by default.

If we do make Java opt-in, what do you think about phrasing it like this?

```nix
{ lib
, bundlerApp
, bundlerUpdateScript
, makeWrapper
, enableDitaa ? false, enablePlantUml ? false, jre
}:

let
  # asciidoctor-diagram vendors JARs for ditaa and PlantUML
  path = lib.makeBinPath (lib.optional (enableDitaa || enablePlantUml) jre);
in
```

I can imagine someone thinking “I don’t want Java” or “I do want ditaa”, but “I do want Java” is probably a rare perspective.
