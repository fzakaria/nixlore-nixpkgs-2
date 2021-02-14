From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-check-hook: Split disabledTestFiles on whitespace
Date: Sun, 14 Feb 2021 21:12:24 +0000
Message-ID: <113153.c778842645@nixpkgs.nixlore.dev>
In-Reply-To: <113153@nixpkgs.nixlore.dev>
References: <113153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113153#issuecomment-778842645
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternately, we could emulate __structuredAttrs by unambiguously encoding the attribute into a string in buildPythonPackage and then decoding it into a bash array at the beginning of the builder (e.g. in ¿preHook?).

Am I understanding this correctly?
1. buildPythonPackage would take `disabledTestFiles` and JSON-encode (or similar) it into an "internal" string called like `__internalDisabledTestFilesJson`.
2. That string would then become an environment variable inside the bash builder.
3. At some point at the beginning of the builder, that environment variable would be unpacked into a bash variable called disabledTestFiles of type array?
   3a. I suppose if there was already a disabledTestFiles array in bash that someone had set inside a preCheck, then they might conflict. Hopefully nobody has started doing that yet?
