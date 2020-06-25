From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mkFont derivation for unified font packaging
Date: Thu, 25 Jun 2020 21:46:25 +0000
Message-ID: <91518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91518
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Font package derivations in nixpkgs aren't particularly organized: They fall into just a handful of patterns, but in a cargo culted rather than organized fashion. Several decisions that should be subject to policy are pretty much taken at random, e.g. whether license files should be packaged, whether woff/woff2/eot/svg files should be packaged, what path to use for each particular font type, etc.

###### Things done

This PR introduces a `mkFont` derivation, which specifies a generic installPhase that fits for the majority of font packages. @puzzlewolf and I migrated some ~190 font packages over to it, and most of them are now trivial derivations that contain only `pname+version+src+meta`. We also did a general cleanup for consistency. Between all those files we dropped some 1k lines of code :)

Obviously we picked the low hanging fruit here, and the remaining font derivations are slightly more complicated to rewrite for `mkFont`.

###### Open questions

This PR is a draft currently, and there are still some open questions. In particular I'd appreciate some thoughts on the following points:

* Should woff/woff2/eot files be packaged? Other distributions seem to eschew these formats, see this [fontconfig issue](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/issues/92).
* Some derivations used different outputs for different font formats. I don't do that now, but perhaps it's useful? Either way, `mkFont` can consistently apply those kinds of policies for whatever font packages it's used for :)
* Should license files be packaged? This was inconsistent between derivations, and my overall impression was that only OFL fonts had their license shipped - however the OFL [explicitly allows](http://scripts.sil.org/cms/scripts/page.php?site_id=nrsi&id=OFL_web) (in paragraph two) to simply reference it from machine-readable metadata fields.
* The `installPhase` *could* be made more complicated to offer more features, such as `includeOnly` or `renameFiles` directives. I decided to keep it simple for now, derivations can always override whatever they want (or just use `mkDerivation`, of course).

Anyways, overall I think this is a significant improvement wrt font packaging consistency :tada:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91518
base-commit: 8c74f97c15d09cac2012a17e680dcf8086f0ee5e
