From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmakeFlags cannot parse spaces
Date: Tue, 01 Nov 2022 12:42:24 +0000
Message-ID: <114044.c1298454089@nixpkgs.nixlore.dev>
In-Reply-To: <114044@nixpkgs.nixlore.dev>
References: <114044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114044#issuecomment-1298454089
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by just looking at the source I find https://github.com/NixOS/nixpkgs/blob/34e17488ab3b989d16112a890044e3077d957550/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L39 this pattern. I think bash transform array to string thus splitting get wrong. Can you modify this so everywhere cmakeFlags is used it is treated with bash array syntax. If you do push to a branch to ease review.
