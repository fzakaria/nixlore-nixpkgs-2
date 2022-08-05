From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudatoolkit_11_7: init at 11.7.0
Date: Fri, 05 Aug 2022 22:37:14 +0000
Message-ID: <179912.c1207069222@nixpkgs.nixlore.dev>
In-Reply-To: <179912@nixpkgs.nixlore.dev>
References: <179912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179912#issuecomment-1207069222
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the case where the CUDA version is not in `tensorRTDefaultVersion` is not handled, which is why adding CUDA 11.7 broke eval.  I'm not sure how best to handle this case.  Perhaps define a default version for CUDA 11.7, and let the logic in `generic.nix` mark it as broken, because 11.7 is not in the list of supported CUDA versions, but it will at least evaluate.
