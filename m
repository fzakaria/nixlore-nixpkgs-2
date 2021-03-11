From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nixos/acme regression: chown: Operation not permitted
Date: Thu, 11 Mar 2021 20:21:05 +0000
Message-ID: <115976.c797022915@nixpkgs.nixlore.dev>
In-Reply-To: <115976@nixpkgs.nixlore.dev>
References: <115976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115976#issuecomment-797022915
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a way it's weird that the code tries to do `chown` as non-root user, because it'll always fail if the ownership is not already correct. But maybe the point is just to _verify_ the ownership?

Thanks, adding back that message will help. Maybe even print the command the user should run ( `sudo chmod ...`)?
