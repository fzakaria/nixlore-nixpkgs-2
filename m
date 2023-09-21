From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.stringLike: init
Date: Thu, 21 Sep 2023 20:07:04 +0000
Message-ID: <256353.c1730227033@nixpkgs.nixlore.dev>
In-Reply-To: <256353@nixpkgs.nixlore.dev>
References: <256353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256353#issuecomment-1730227033
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder, could `types.str` (and all types on top of it) use `check = isStringLike` and coerce using `toString`?

As @roberth said, it might be a bit unintuitive whether `str` coerces things using `toString` or interpolation, meanwhile `stringLike` preserving the original type seems fitting for the name

> Also, are there more than just the linked use-case?

I can see `str` being used as a stricter version of `stringLike` when store paths are not ideal, e.g. names and descriptions might want to use `str`, but environment variables and possibly relative directory paths might want to use `stringLike`
