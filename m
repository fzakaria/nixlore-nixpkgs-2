From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper should respect positional arguments after end of options
Date: Thu, 27 Apr 2023 02:56:43 +0000
Message-ID: <228136.c1524543417@nixpkgs.nixlore.dev>
In-Reply-To: <228136@nixpkgs.nixlore.dev>
References: <228136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228136#issuecomment-1524543417
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume a fix would be along the lines of removing positional arguments after `--` from `params` in `cc-wrapper.sh` immediately after the call to `expandResponseParams`. Then handle these if necessary in subsequent loops and then append after `extraAfter` at the end.
