From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser fails to start with webkit backend
Date: Thu, 16 Jul 2020 16:34:23 +0000
Message-ID: <93273.c659528370@nixpkgs.nixlore.dev>
In-Reply-To: <93273@nixpkgs.nixlore.dev>
References: <93273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93273#issuecomment-659528370
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The qtwebkit backend was disabled in 8df467ebd6f50eec35f42209e2282df33f32441d. Apparently at the time there was talk about dropping the backend but eventually they decided to keep it for a while. In any case here's what the current README says about it

> The latest QtWebKit release is based on old WebKit revision with known unpatched vulnerabilities. Please use it carefully and avoid visiting untrusted websites and using it for transmission of sensitive data.

Soo, we could revert the commit but it seems it's going to be [dropped in a couple years](https://github.com/qutebrowser/qutebrowser/issues/4039#issuecomment-642067027) anyway.

> Forcing the backend in the resulting error dialog does nothing.

This is the reason, it looks like a variable that points to the qutebrowser executable is not actually resolved:
```
Traceback (most recent call last):
  File "/nix/store/nr58vw4zcr5sfw9xn7zfqxq5w2vpr9zq-qutebrowser-1.11.1/lib/python3.7/site-packages/qutebrowser/misc/quitter.py", line 193, in restart
    subprocess.Popen(args)
  File "/nix/store/vhnb9dk5py14by8rfrb45a0pi1cy4lk9-python3-3.7.6/lib/python3.7/subprocess.py", line 800, in __init__
    restore_signals, start_new_session)
  File "/nix/store/vhnb9dk5py14by8rfrb45a0pi1cy4lk9-python3-3.7.6/lib/python3.7/subprocess.py", line 1551, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: '@qutebrowser@': '@qutebrowser@'
```
