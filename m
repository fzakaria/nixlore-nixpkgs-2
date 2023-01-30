From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Docs/fix: make doc-strings nixdoc compliant
Date: Mon, 30 Jan 2023 12:28:44 +0000
Message-ID: <213570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213570
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

As described in the title: all (multiline) doc-strings are re-formatted because they lead to confusing documentation format, when interpreted as markdown or rich-text. 


The following Formats are generally problematic:

###### Spurious asterisks (*)

Could be interpreted as bullet-list 

Fix: just use regular multiline-comment syntax `/*  */` don't start every line with `*`

###### Wrong example notations:

`Examples`: -> `Example:`

Nixdoc currently is very pedantic about that exact string.

###### This makes trivial-builders discoverable

- Currently the "trivial-builders" do not appear in the [manual](https://nixos.org/manual/nixos/stable/) (please correct me if i am wrong)
- [https://noogle.dev](https://noogle.dev/?term=%22trivial-builders%22)  makes them discoverable currently.

###### Things done

- Built on platform(s)
  - [x] nixdoc
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213570
base-commit: c7aff87387e4af183b58292d92e612289a587436
