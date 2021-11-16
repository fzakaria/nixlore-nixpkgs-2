From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Tue, 16 Nov 2021 17:20:57 +0000
Message-ID: <146267.rc750499985@nixpkgs.nixlore.dev>
In-Reply-To: <146267.rc750460766@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev> <146267.rc750460766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r750499985
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/online-judge-tools/default.nix b/pkgs/tools/misc/online-judge-tools/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    makeWrapperArgs=(
> +      --prefix PATH : ${lib.makeBinPath [ git ]}
> +      --prefix PYTHONPATH : ${
> +        with python3Packages;
> +        python3Packages.makePythonPath [ colorlog jinja2 markdown toml ]
> +      }
> +    )
> +  '';

@jonringer I tried again, and it didn't work.
```nix
  propagatedBuildInputs =
    [ colorama colorlog jinja2 markdown online-judge-api-client requests toml ];
```
```
$ ./result/bin/oj dl https://judge.yosupo.jp/problem/predecessor_problem
[INFO] online-judge-tools 11.5.1 (+ online-judge-api-client 10.10.0)
[INFO] load cookie from: /home/sei40kr/.local/share/online-judge-tools/cookie.jar
git version 2.33.1
[INFO] $ /nix/store/zhf7xxp7k1605wirn29kylg1x2bl4pq3-git-2.33.1/bin/git -C /home/sei40kr/.cache/online-judge-tools/library-checker-problems pull
Already up to date.
[INFO] $ /nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/bin/python3.9 /home/sei40kr/.cache/online-judge-tools/library-checker-problems/generate.py /home/sei40kr/.cache/online-judge-tools/library-checker-problems/datastructure/predecessor_problem/info.toml
Traceback (most recent call last):
  File "/home/sei40kr/.cache/online-judge-tools/library-checker-problems/generate.py", line 20, in <module>
    import toml
ModuleNotFoundError: No module named 'toml'
[ERROR] the generate.py failed: check https://github.com/yosupo06/library-checker-problems/issues
[ERROR] Command '['/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/bin/python3.9', '/home/sei40kr/.cache/online-judge-tools/library-checker-problems/generate.py', '/home/sei40kr/.cache/online-judge-tools/library-checker-problems/datastructure/predecessor_problem/info.toml']' returned non-zero exit status 1.
Traceback (most recent call last):
  File "/nix/store/2hwcphm0fbsia17frii22nac3z6cj1s3-online-judge-tools-11.5.1/lib/python3.9/site-packages/onlinejudge_command/main.py", line 101, in main
    sys.exit(run_program(parsed, parser=parser))
  File "/nix/store/2hwcphm0fbsia17frii22nac3z6cj1s3-online-judge-tools-11.5.1/lib/python3.9/site-packages/onlinejudge_command/main.py", line 61, in run_program
    if not subcommand_download.run(args):
  File "/nix/store/2hwcphm0fbsia17frii22nac3z6cj1s3-online-judge-tools-11.5.1/lib/python3.9/site-packages/onlinejudge_command/subcommand/download.py", line 120, in run
    samples = problem.download_sample_cases(session=sess)
  File "/nix/store/vsz2g3a9hvbax771kicngc7yqc0pcppw-python3.9-online-judge-api-client-10.10.0/lib/python3.9/site-packages/onlinejudge/service/library_checker.py", line 78, in download_sample_cases
    self._generate_test_cases_in_cloned_repository()
  File "/nix/store/vsz2g3a9hvbax771kicngc7yqc0pcppw-python3.9-online-judge-api-client-10.10.0/lib/python3.9/site-packages/onlinejudge/service/library_checker.py", line 108, in _generate_test_cases_in_cloned_repository
    subprocess.check_call(command, stdout=sys.stderr, stderr=sys.stderr)
  File "/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/subprocess.py", line 373, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/bin/python3.9', '/home/sei40kr/.cache/online-judge-tools/library-checker-problems/generate.py', '/home/sei40kr/.cache/online-judge-tools/library-checker-problems/datastructure/predecessor_problem/info.toml']' returned non-zero exit status 1.
```
