From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sssd_be crashes in 22.11
Date: Mon, 02 Jan 2023 17:56:19 +0000
Message-ID: <205859.c1369120085@nixpkgs.nixlore.dev>
In-Reply-To: <205859@nixpkgs.nixlore.dev>
References: <205859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205859#issuecomment-1369120085
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wucke13 I think it might be better to tell samba to not use the bundled talloc. Patching the bundled talloc would be more of a hassle to maintain. SSSD also depends on the nix versions of LDB and tevent. Samba is built with their bundled versions. Mismatches for those might also cause issues in the future.
