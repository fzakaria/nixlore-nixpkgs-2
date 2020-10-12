From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scrapy: 2.3.0 -> 2.4.0
Date: Mon, 12 Oct 2020 01:29:05 +0000
Message-ID: <100283.rc502996747@nixpkgs.nixlore.dev>
In-Reply-To: <100283.patch.84c3e0abf4c8@nixpkgs.nixlore.dev>
References: <100283@nixpkgs.nixlore.dev> <100283.patch.84c3e0abf4c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100283#discussion_r502996747
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
> @@ -63,19 +62,28 @@ buildPythonPackage rec {
> [...]
>  
> +  pytestFlagsArray = [
> +    "--ignore=tests/test_proxy_connect.py"
> +    "--ignore=tests/test_utils_display.py"
> +    "--ignore=tests/test_command_check.py"
> +    "--deselect=tests/test_feedexport.py::FTPFeedStorageTest"
> +    "--deselect=tests/test_request_left.py::TestCatching::test_noconnect"
> +    "--deselect=tests/test_crawl.py::CrawlTestCase::test_retry_dns_error"

for individual tests, you can do 
```suggestion
    disabledTests = [ "test_retry_dns_error" ];
```
easier to read than `--deselect={path}::{Module}::{method}`
