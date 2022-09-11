From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update.nix: exit with nonzero exit code when script fails
Date: Sun, 11 Sep 2022 12:10:15 +0000
Message-ID: <190737.r1103291768@nixpkgs.nixlore.dev>
In-Reply-To: <190737@nixpkgs.nixlore.dev>
References: <190737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190737#pullrequestreview-1103291768
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for noticing this. I verified that it works as expected. Though ideally, we would clean the output a bit more:
```
 - dconf-editor-3.38.3: UPDATING ...
 - devhelp-41.2: UPDATING ...
 - eog-42.3: UPDATING ...
 - file-roller-3.42.0: UPDATING ...
 - dconf-editor-3.38.3: ERROR

--- SHOWING ERROR LOG FOR dconf-editor-3.38.3 ----------------------



--- SHOWING ERROR LOG FOR dconf-editor-3.38.3 ----------------------
Traceback (most recent call last):
  File "/nix/store/r45r2pgwm269ljknck0ynrqiw4ikv0w5-update.py", line 55, in run_update_script
    update_process = await check_subprocess('env', f"UPDATE_NIX_ATTR_PATH={package['attrPath']}", *update_script_command, stdout=asyncio.subprocess.PIPE, stderr=asyncio.subprocess.PIPE, cwd=worktree)
  File "/nix/store/r45r2pgwm269ljknck0ynrqiw4ikv0w5-update.py", line 33, in check_subprocess
    raise error
__main__.CalledProcessError

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/r45r2pgwm269ljknck0ynrqiw4ikv0w5-update.py", line 233, in <module>
    main(args.max_workers, args.keep_going, args.commit, args.packages)
  File "/nix/store/r45r2pgwm269ljknck0ynrqiw4ikv0w5-update.py", line 214, in main
    asyncio.run(start_updates(max_workers, keep_going, commit, packages))
  File "/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/lib/python3.10/asyncio/runners.py", line 44, in run
    return loop.run_until_complete(main)
  File "/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/lib/python3.10/asyncio/base_events.py", line 646, in run_until_complete
    return future.result()
  File "/nix/store/r45r2pgwm269ljknck0ynrqiw4ikv0w5-update.py", line 197, in start_updates
    raise e
  File "/nix/store/r45r2pgwm269ljknck0ynrqiw4ikv0w5-update.py", line 190, in start_updates
    await updaters
  File "/nix/store/r45r2pgwm269ljknck0ynrqiw4ikv0w5-update.py", line 155, in updater
    await run_update_script(nixpkgs_root, merge_lock, temp_dir, package, keep_going)
  File "/nix/store/r45r2pgwm269ljknck0ynrqiw4ikv0w5-update.py", line 75, in run_update_script
    raise UpdateFailedException(f"Updating {package['name']} failed with exit code {e.process.returncode}")
__main__.UpdateFailedException: Updating dconf-editor-3.38.3 failed with exit code 1
```

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
