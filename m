From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.detectron2: fix build
Date: Thu, 24 Aug 2023 22:15:38 +0000
Message-ID: <251151.c1692485096@nixpkgs.nixlore.dev>
In-Reply-To: <251151@nixpkgs.nixlore.dev>
References: <251151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251151#issuecomment-1692485096
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada the building of c extension is failing to due to missing pybind11. in torch derivation, USE_BIND11 is recently changed to USE_PYBIND11. and the comment above the change said it prevents pybind11 from leaking. so from now on , detectron2 need to explicitly add pybind11 to your buildinputs. instead of using pybind11 implicitly came from torch. I believe that's for all platforms.
