From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] chromium.withPackages/chromium-extensions: init
Date: Sun, 11 Oct 2020 04:54:18 +0000
Message-ID: <98014.c706649947@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014#issuecomment-706649947
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally got around to testing a commit patching chromium. It does seem to successfully persist extension id's across extension rebuilds but the state does not persist <s>and it appears to introduce some sort of extension database corruption</s> *(after rebasing and rebuilding I can no longer reproduce any error message so they would seem to have been unrelated)*.

For the record I did consider patching in the full id (rather than the current approach of using the name within chromium to generate a consistent id) and decided against it. It would basically require implementing the id_util.cc file in nix and I don't see a lot of value in that. Also the `ConvertHexadecimalToIDAlphabet` method doesn't seem trivial to implement in nix.
