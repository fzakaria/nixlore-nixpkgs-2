From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytestCheckHook: Switch from `python -m pytest` to simply `pytest`?
Date: Fri, 15 Sep 2023 13:19:51 +0000
Message-ID: <255262.c1721272237@nixpkgs.nixlore.dev>
In-Reply-To: <255262@nixpkgs.nixlore.dev>
References: <255262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255262#issuecomment-1721272237
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference:

pytestCheckHook is defined in `pkgs/development/interpreters/python/hooks/pytest-check-hook.sh`

And I think that -m behavior is to allow using a interpreter specific for testing. I don't know the usecases of this approach exactly as I am not the author of the hook.

Do you think that an option to disable this behaviour and use pytest directly would be better?

Like instead of that `eval "@pythonCheckInterpreter@ $args"` some kind of check that if a flag is enabled then `pytest $args`?
