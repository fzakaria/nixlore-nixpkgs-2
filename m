From: "apeschar" <apeschar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: stop container using backend
Date: Thu, 26 Oct 2023 12:53:44 +0000
Message-ID: <248315.c1781065291@nixpkgs.nixlore.dev>
In-Reply-To: <248315@nixpkgs.nixlore.dev>
References: <248315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248315#issuecomment-1781065291
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis

Would you consider merging this fix for stopping Podman containers?

Currently `podman stop` is never called because `$SERVICE_RESULT` is `success`, and thus the container doesn't stop unless its all processes respect `SIGTERM`.
