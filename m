From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] castopod: 1.6.4 -> 1.6.5, some fixes
Date: Mon, 30 Oct 2023 17:15:53 +0000
Message-ID: <260518.c1785695436@nixpkgs.nixlore.dev>
In-Reply-To: <260518@nixpkgs.nixlore.dev>
References: <260518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260518#issuecomment-1785695436
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt, thank you for getting into this!

However, it seems that the problem is more general, as now selenium is tied with [selenium-manager](https://www.selenium.dev/documentation/selenium_manager/) (which Nix obviously doesn't use), which downloads browsers/drivers. [Changes in selenium upstream](https://github.com/SeleniumHQ/selenium/commit/6176d7ec65#diff-1e444af73ad0e1c989ee6c2b0e03dd257071fe4a165e450a23bd86bea7d26323L25) have made [`substituteInPlace` call](https://github.com/NixOS/nixpkgs/blob/66f99272aa70bb8e085dd6b94072796bdb83ce0b/pkgs/development/python-modules/selenium/default.nix#L30) obsolete.

I've tried your downstream fix:
```
vm-test-run-castopod> client #   File "/nix/store/6w72wswxqz79xdg7yzqszqjv0idsa211-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/common/driver_finder.py", line 38, in get_path
vm-test-run-castopod> client #     path = SeleniumManager().driver_location(options) if path is None else path
vm-test-run-castopod> client #            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-castopod> client #   File "/nix/store/6w72wswxqz79xdg7yzqszqjv0idsa211-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/common/selenium_manager.py", line 78, in driver_location
vm-test-run-castopod> client #     args = [str(self.get_binary()), "--browser", browser]
vm-test-run-castopod> client #                 ^^^^^^^^^^^^^^^^^
vm-test-run-castopod> client #   File "/nix/store/6w72wswxqz79xdg7yzqszqjv0idsa211-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/common/selenium_manager.py", line 62, in get_binary
vm-test-run-castopod> client #     raise WebDriverException(f"Unable to obtain working Selenium Manager binary; {path}")
vm-test-run-castopod> client # selenium.common.exceptions.WebDriverException: Message: Unable to obtain working Selenium Manager binary; /nix/store/6w72wswxqz79xdg7yzqszqjv0idsa211-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/common/linux/selenium-manager
vm-test-run-castopod> client # 
vm-test-run-castopod> client # 
vm-test-run-castopod> client # The above exception was the direct cause of the following exception:
vm-test-run-castopod> client # 
vm-test-run-castopod> client # Traceback (most recent call last):
vm-test-run-castopod> client #   File "/run/current-system/sw/bin/browser-test", line 10, in <module>
vm-test-run-castopod> client #     driver = Firefox(options=options)
vm-test-run-castopod> client #              ^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-castopod> client #   File "/nix/store/6w72wswxqz79xdg7yzqszqjv0idsa211-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/firefox/webdriver.py", line 59, in __init__
vm-test-run-castopod> client #     self.service.path = DriverFinder.get_path(self.service, options)
vm-test-run-castopod> client #                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-castopod> client #   File "/nix/store/6w72wswxqz79xdg7yzqszqjv0idsa211-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/common/driver_finder.py", line 41, in get_path
vm-test-run-castopod> client #     raise NoSuchDriverException(msg) from err
vm-test-run-castopod> client # selenium.common.exceptions.NoSuchDriverException: Message: Unable to obtain driver for firefox using Selenium Manager.; For documentation on this error, please visit: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors/driver_location
```
