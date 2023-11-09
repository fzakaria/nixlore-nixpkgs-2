From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Thu, 09 Nov 2023 13:48:34 +0000
Message-ID: <242666.c1803866452@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1803866452
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mentioned this on Matrix, but I wanted to document it here. These are the known limitations of `overrideSDK`.
- It doesn’t support all dependency attributes (only common ones like `buildInputs`, `nativeBuildInputs`),
- It doesn’t check other files for propagated inputs (e.g., the CMake file in abseill-cpp propagating CF);
- It needs more special casing added source-based components that have different names;
- It doesn’t support private frameworks (which have a different name and fail the heuristic); and
- It doesn’t support non-framework SDK components like `libs` (and it needs to update `apple_sdk.version`).
