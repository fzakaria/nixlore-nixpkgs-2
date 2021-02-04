From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [A rather critical bugfix] fetchzip: fix `extraPostFetch` concatenation
Date: Thu, 04 Feb 2021 15:11:43 +0000
Message-ID: <111932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111932
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4a5c49363a58e711c2016b9ebb6f642e3c9c1be5 added some more commands after
`extraPostFetch` but concatenated them without a separating newline.

Which means, that since that commit

  fetchzip { ..., extraPostFetch = ''rm -f "$out"/some-file''; }

now actually runs the following shell command

  rm -f "$out"/some-file"chmod -R a-w "$out"

thus deleting "$out". Which is very unfortunate.

Especially since this actually happens on master for all `fetchFromBitbucket`
derivations. But since the results are fixed-output users bulding with hydra
cache enabled are not hitting this for not recently updated derivations yet.

Closes #108887, which does the same thing -- I found it after I made this one -- and, IMHO, is a bit uglier, so I'm PRing this one.

Merge either one ASAP.

/cc @vcunat @grahamc @dbueno @SuperSandro2000 @metadark @bhipple

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111932
base-commit: 25d09bddd609811ef0072129455469cd1cc8f256
