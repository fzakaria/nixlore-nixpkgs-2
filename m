From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmakeFlags cannot parse spaces
Date: Tue, 01 Nov 2022 13:26:32 +0000
Message-ID: <114044.c1298508297@nixpkgs.nixlore.dev>
In-Reply-To: <114044@nixpkgs.nixlore.dev>
References: <114044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114044#issuecomment-1298508297
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Et7f3 Nixpkgs does not pass `cmakeFlags` as an array currently, so it will be a string no matter what you do on the bash side. We need `_structuredAttrs` (e.g. https://github.com/NixOS/nixpkgs/pull/85042) or work around on Nix side with BC-breaking hacks like https://github.com/NixOS/nixpkgs/commit/2e55b7301bdfa9a5a5e0dfa18bb99d9a2c13e12d.
