From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Tue, 20 Oct 2020 16:48:25 +0000
Message-ID: <93327.c712997853@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-712997853
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is now being blocked by https://github.com/NixOS/nixpkgs/issues/101094 

I ran the script (45 hour runtime) and built the 20gb version index (uncompressed), only to realize I must use the `--json` option because there is no way to extract the `pname` from the version name. The pname can contain dashes and the version can contain dashes and they're joined by a dash. And, there some packages both sides use dashes in the name, meaning theres no way to know what part is the name and what part is the version (I should've remembered the title of issue) . There's no way (AFAIK) to get the version and pname separately without the `--json` option.

The revised script is ready, but fails because of #101094. The script is somewhat more complicated now because it needs to enumerate the commit hashes and pnames in order to keep the output size a few orders of magnitude below the 20Gb level.
