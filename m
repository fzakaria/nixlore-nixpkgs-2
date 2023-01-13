From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: Process xxx (QtWebEngineProc) of user xxx dumped core.
Date: Fri, 13 Jan 2023 16:17:36 +0000
Message-ID: <204541.c1382075537@nixpkgs.nixlore.dev>
In-Reply-To: <204541@nixpkgs.nixlore.dev>
References: <204541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204541#issuecomment-1382075537
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found more information regarding the coredumps in my systemd journal. The errors are:

1. terminate called after throwing an instance of 'std::logic_error
2.   what():  basic_string::_M_construct null not valid

```
Fri 2023-01-13 01:38:30.407816 EST 
    _TRANSPORT=stdout
    PRIORITY=6
    _UID=1000
    _GID=100
    _CAP_EFFECTIVE=0
    _MACHINE_ID=xxx
    _HOSTNAME=xxx
    _RUNTIME_SCOPE=system
    SYSLOG_IDENTIFIER=xsession
    _AUDIT_SESSION=1
    _AUDIT_LOGINUID=1000
    _SYSTEMD_CGROUP=/user.slice/user-1000.slice/session-1.scope
    _SYSTEMD_SESSION=1
    _SYSTEMD_OWNER_UID=1000
    _SYSTEMD_UNIT=session-1.scope
    _SYSTEMD_SLICE=user-1000.slice
    _SYSTEMD_USER_SLICE=-.slice
    _COMM=QtWebEngineProc
    _EXE=/nix/store/67m3pzzlmjsd22s5nqxr6lx5ikcipwvp-qtwebengine-5.15.11/libexec/QtWebEngineProcess
    MESSAGE=terminate called after throwing an instance of 'std::logic_error'
    _CMDLINE="/nix/store/67m3pzzlmjsd22s5nqxr6lx5ikcipwvp-qtwebengine-5.15.11/libexec/QtWebEngineProcess --type=utility --utility-sub-type=audio.m>
    _BOOT_ID=xxx
    _STREAM_ID=xxx
    _SYSTEMD_INVOCATION_ID=xxx
    _PID=4937

```


```
Fri 2023-01-13 01:38:30.407816 EST 
    _TRANSPORT=stdout
    PRIORITY=6
    _UID=1000
    _GID=100
    _CAP_EFFECTIVE=0
    _MACHINE_ID=xxx
    _HOSTNAME=xxx
    _RUNTIME_SCOPE=system
    SYSLOG_IDENTIFIER=xsession
    _AUDIT_SESSION=1
    _AUDIT_LOGINUID=1000
    _SYSTEMD_CGROUP=/user.slice/user-1000.slice/session-1.scope
    _SYSTEMD_SESSION=1
    _SYSTEMD_OWNER_UID=1000
    _SYSTEMD_UNIT=session-1.scope
    _SYSTEMD_SLICE=user-1000.slice
    _SYSTEMD_USER_SLICE=-.slice
    _COMM=QtWebEngineProc
    _EXE=/nix/store/67m3pzzlmjsd22s5nqxr6lx5ikcipwvp-qtwebengine-5.15.11/libexec/QtWebEngineProcess
    _CMDLINE="/nix/store/67m3pzzlmjsd22s5nqxr6lx5ikcipwvp-qtwebengine-5.15.11/libexec/QtWebEngineProcess --type=utility --utility-sub-type=audio.m>
    MESSAGE=  what():  basic_string::_M_construct null not valid
    _BOOT_ID=xxx
    _STREAM_ID=xxx
    _SYSTEMD_INVOCATION_ID=xxx
    _PID=4937
```
