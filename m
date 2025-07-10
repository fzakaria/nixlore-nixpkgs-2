From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-03-04
Date: Thu, 10 Jul 2025 21:41:54 +0000
Message-ID: <219444.rc2198810734@nixpkgs.nixlore.dev>
In-Reply-To: <219444.patch.6d87b5b48ef0@nixpkgs.nixlore.dev>
References: <219444@nixpkgs.nixlore.dev> <219444.patch.6d87b5b48ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219444#discussion_r2198810734
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
> @@ -32,37 +32,62 @@ buildPythonPackage rec {
> [...]
> +    "--deselect=tests/test_skip_repeats_queue.py::test_eventlet_monkey_patching"
> +    "--deselect=tests/test_fsevents.py::test_recursive_check_accepts_relative_paths"
> +    # fsevents:fsevents.py:318 Unhandled exception in FSEventsEmitter
> +    "--deselect=tests/test_fsevents.py::test_watchdog_recursive"
> +    # SystemError: Cannot start fsevents stream. Use a kqueue or polling observer...
> +    "--deselect=tests/test_fsevents.py::test_add_watch_twice"
> +    # fsevents:fsevents.py:318 Unhandled exception in FSEventsEmitter
> +    "--deselect=ests/test_fsevents.py::test_recursive_check_accepts_relative_paths"

There seems to be a typo in the path. Is this deselection effective?
