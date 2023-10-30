From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] castopod: 1.6.4 -> 1.6.5, some fixes
Date: Mon, 30 Oct 2023 15:01:08 +0000
Message-ID: <260518.c1785410436@nixpkgs.nixlore.dev>
In-Reply-To: <260518@nixpkgs.nixlore.dev>
References: <260518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260518#issuecomment-1785410436
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebasing, selenium driver is unable to initialize, hence NixOS tests cannot run:
```
vm-test-run-castopod> client # Traceback (most recent call last):
vm-test-run-castopod> client #   File "/nix/store/jdm5chqkmh3z0wbip7r165fas3bfg1y4-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/common/driver_finder.py", line 38, in get_path
vm-test-run-castopod> client #     path = SeleniumManager().driver_location(options) if path is None else path
vm-test-run-castopod> client #            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-castopod> client #   File "/nix/store/jdm5chqkmh3z0wbip7r165fas3bfg1y4-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/common/selenium_manager.py", line 78, in driver_location
vm-test-run-castopod> client #     args = [str(self.get_binary()), "--browser", browser]
vm-test-run-castopod> client #                 ^^^^^^^^^^^^^^^^^
vm-test-run-castopod> client #   File "/nix/store/jdm5chqkmh3z0wbip7r165fas3bfg1y4-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/common/selenium_manager.py", line 57, in get_binary
vm-test-run-castopod> client #     if not path.is_file() and os.environ["CONDA_PREFIX"]:
vm-test-run-castopod> client #                               ~~~~~~~~~~^^^^^^^^^^^^^^^^
vm-test-run-castopod> client #   File "<frozen os>", line 679, in __getitem__
vm-test-run-castopod> client # KeyError: 'CONDA_PREFIX'
vm-test-run-castopod> client # 
vm-test-run-castopod> client # The above exception was the direct cause of the following exception:
vm-test-run-castopod> client # 
vm-test-run-castopod> client # Traceback (most recent call last):
vm-test-run-castopod> client #   File "/run/current-system/sw/bin/browser-test", line 10, in <module>
vm-test-run-castopod> client #     driver = Firefox(options=options)
vm-test-run-castopod> client #              ^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-castopod> client #   File "/nix/store/jdm5chqkmh3z0wbip7r165fas3bfg1y4-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/firefox/webdriver.py", line 59, in __init__
vm-test-run-castopod> client #     self.service.path = DriverFinder.get_path(self.service, options)
vm-test-run-castopod> client #                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-castopod> client #   File "/nix/store/jdm5chqkmh3z0wbip7r165fas3bfg1y4-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/common/driver_finder.py", line 41, in get_path
vm-test-run-castopod> client #     raise NoSuchDriverException(msg) from err
vm-test-run-castopod> client # selenium.common.exceptions.NoSuchDriverException: Message: Unable to obtain driver for firefox using Selenium Manager.; For documentation on this error, please visit: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors/driver_location
```
[2023-09-15 selenium has been updated in nixpkgs](https://github.com/NixOS/nixpkgs/commit/612f8e91417ec1985cc865b7c2b42819f7a0ece9), what supposedly broke its compatibility with the gecko driver.
