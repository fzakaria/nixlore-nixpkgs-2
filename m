From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2021.3.4 -> 2021.4.0
Date: Thu, 08 Apr 2021 00:49:05 +0000
Message-ID: <118758.c815367558@nixpkgs.nixlore.dev>
In-Reply-To: <118758@nixpkgs.nixlore.dev>
References: <118758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118758#issuecomment-815367558
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Down to one failing test, introduced in https://github.com/home-assistant/core/commit/9a686d148e5d98e559fccccb9ba6fcd28adaf1e5.
```
__________________ test_check_package_version_does_not_match ___________________
[gw30] linux -- Python 3.8.8 /nix/store/5470xw15wnn972ap0c4f7q642z4nvh6f-python3-3.8.8/bin/python3.8

    def test_check_package_version_does_not_match():
        """Test for version mismatch."""
        installed_package = list(pkg_resources.working_set)[0].project_name
        assert not package.is_installed(f"{installed_package}==999.999.999")
>       assert not package.is_installed(f"{installed_package}>=999.999.999")
E       AssertionError: assert not True
E        +  where True = <function is_installed at 0x7ffff45e4040>('homeassistant>=999.999.999')
E        +    where <function is_installed at 0x7ffff45e4040> = package.is_installed

tests/util/test_package.py:257: AssertionError
```
It uses `pkg_resources`, which iirc comes from `setuptools` to check if a package is installed. I'm not sure that can work for us. @FRidh?

https://github.com/home-assistant/core/blob/8e6238ff611b8f57b45db3ccdbbd144e5e2dc66c/homeassistant/util/package.py#L31-L57

Edit: Well, disabled for now.
