From: "leonvonrabenmond" <leonvonrabenmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Thu, 29 Sep 2022 10:17:06 +0000
Message-ID: <186697.c1262071304@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#issuecomment-1262071304
X-GitHub-Login: leonvonrabenmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The best option would be if quarto would just pickup the packages from PATH and they are not set in the wrapper.

If I recall correctly, we did manage to partially get this to work in parts atleast, but the issue was, among others, that some packages did not set their PATHs correctly. 

> For example if I want to use this with Julia

Julia uses the `IJulia` kernel for jupyter, but the sadly, quarto does not find jupyter unless it is installed directly as a python package. We could maybe makes this work if we fix all the PATHs. I believe python3 gets found normally, but I have no clue about R. 

We could either try and fix the jupyter pathing issue or just remove all but it (assuming R is found normally) I guess...
