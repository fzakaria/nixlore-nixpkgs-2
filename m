From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.splinter: fix build
Date: Sat, 10 Apr 2021 14:16:35 +0000
Message-ID: <119020.r632924509@nixpkgs.nixlore.dev>
In-Reply-To: <119020@nixpkgs.nixlore.dev>
References: <119020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119020#pullrequestreview-632924509
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/119020#issuecomment-817141007)
- [x] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-119020/results/python38Packages.splinter/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from splinter import Browser
/nix/store/1acc7fg84vyfvjkl49blr6xg9gs2v4ng-python3.9-selenium-3.141.0/lib/python3.9/site-packages/selenium/webdriver/firefox/firefox_profile.py:208: SyntaxWarning: "is" with a literal. Did you mean "=="?
  if setting is None or setting is '':
>>> browser = Browser()
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/f6wbpkzc1jysan4a3lsqnzhf56vlbagc-python3.8-splinter-0.14.0/lib/python3.8/site-packages/splinter/browser.py", line 92, in Browser
    return get_driver(driver, *args, **kwargs)
  File "/nix/store/f6wbpkzc1jysan4a3lsqnzhf56vlbagc-python3.8-splinter-0.14.0/lib/python3.8/site-packages/splinter/browser.py", line 70, in get_driver
    raise err
  File "/nix/store/f6wbpkzc1jysan4a3lsqnzhf56vlbagc-python3.8-splinter-0.14.0/lib/python3.8/site-packages/splinter/browser.py", line 66, in get_driver
    return driver(*args, **kwargs)
  File "/nix/store/f6wbpkzc1jysan4a3lsqnzhf56vlbagc-python3.8-splinter-0.14.0/lib/python3.8/site-packages/splinter/driver/webdriver/firefox.py", line 68, in __init__
    self.driver = Firefox(
  File "/nix/store/1acc7fg84vyfvjkl49blr6xg9gs2v4ng-python3.9-selenium-3.141.0/lib/python3.9/site-packages/selenium/webdriver/firefox/webdriver.py", line 160, in __init__
    self.service = Service(
  File "/nix/store/1acc7fg84vyfvjkl49blr6xg9gs2v4ng-python3.9-selenium-3.141.0/lib/python3.9/site-packages/selenium/webdriver/firefox/service.py", line 44, in __init__
    log_file = open(log_path, "a+") if log_path is not None and log_path != "" else None
OSError: [Errno 30] Read-only file system: 'geckodriver.log'
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
