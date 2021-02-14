From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-check-hook: Split disabledTestFiles on whitespace
Date: Sun, 14 Feb 2021 21:01:58 +0000
Message-ID: <113153.c778841244@nixpkgs.nixlore.dev>
In-Reply-To: <113153@nixpkgs.nixlore.dev>
References: <113153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113153#issuecomment-778841244
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, we would have `disabledTestFiles` and `disabledTestFilesArray` array. But since renaming the attribute would be a BC break, the names would have to be different.

Alternately, we could emulate `__structuredAttrs` by unambiguously encoding the attribute into a string in `buildPythonPackage` and then decoding it into a bash array at the beginning of the builder (e.g. in ¿`preHook`?).
