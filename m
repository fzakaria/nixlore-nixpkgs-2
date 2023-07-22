From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cling is packaged in a way that makes it slightly inconvenient to work with an external clang
Date: Sat, 22 Jul 2023 14:11:51 +0000
Message-ID: <107970.c1646592836@nixpkgs.nixlore.dev>
In-Reply-To: <107970@nixpkgs.nixlore.dev>
References: <107970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107970#issuecomment-1646592836
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the notification @thomasjm . The situation now is a lot better then it was back in December 2021, as it seems thanks to your contribution in #202114 . However I still think the situation could be better. For instance:

- Almost all patches don't have a comment near them, explaining why upstream won't accept them. It seems you have made contact with upstream in #202114 yet still failed to document the state of these patches that.
- Also, the commit messages there don't conform to Nixpkgs' standard which was irresponsible to commit them like that in the first place IMO, as @RaitoBezarius already mentioned unfortunately  after merging.
- The `prePatch` line:
 
    `echo "add_llvm_external_project(cling)" >> tools/CMakeLists.txt`

  Could have been upstreamed as well.

In general, to make maintenance of a package easier for us, ideally you should strive to convince upstream to add cmake options that make it possible for us to distribute their software. This is relevant for all patches you have there.

One last thing: Next time, if people complain about a package you maintain in Nixpkgs - whether it's just missing an update or whatever and you have a PR open for them to test, cc them for a review **before** you get your PR merged.
