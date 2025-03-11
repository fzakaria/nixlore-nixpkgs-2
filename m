From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Tue, 11 Mar 2025 18:53:09 +0000
Message-ID: <205690.c2715403708@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-2715403708
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extensive use of path globs inside the non-`__structuredAttrs`-compliant attribute `pytestFlagsArray` is blocking the tree-wide migration to `__structuredAttrs`-compliant alternatives (such as `pytestFlags`).

Instead of expanding them inside `preCheck` (which is non-structual), we need a new attribute `enabledTestPaths` similar to `disabledTestPaths` but white-list the path/path globs to run pytest on, and thus the PR NixOS/nixpkgs#386513.

The same PR also provide `enabledTests` and `enabledTestMarks`/`disabledTestMarks` to enhance the structural test selection.
