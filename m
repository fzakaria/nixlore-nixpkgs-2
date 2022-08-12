From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.w3lib: 1.22.0 -> 2.0.1
Date: Fri, 12 Aug 2022 07:10:22 +0000
Message-ID: <186210.c1212799567@nixpkgs.nixlore.dev>
In-Reply-To: <186210@nixpkgs.nixlore.dev>
References: <186210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186210#issuecomment-1212799567
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on darwin intel scapy fails with:
```
___________ CrawlerProcessSubprocess.test_ipv6_default_name_resolver ___________

self = <tests.test_crawler.CrawlerProcessSubprocess testMethod=test_ipv6_default_name_resolver>

    def test_ipv6_default_name_resolver(self):
        log = self.run_script('default_name_resolver.py')
        self.assertIn('Spider closed (finished)', log)
>       self.assertIn("'downloader/exception_type_count/twisted.internet.error.DNSLookupError': 1,", log)
```
and
```
/private/tmp/nix-build-python3.10-scrapy-2.6.2.drv-0/Scrapy-2.6.2/tests/test_spider.py:363:
...
E       twisted.trial.unittest.FailTest: Lists differ: ['http://example.org/SOMEPAGE/ITEM/12.HTML', 'http[58 chars]TML'] != ['http://EXAMPLE.ORG/SOMEPAGE/ITEM/12.HTML', 'http
[58 chars]TML']
E
E       First differing element 0:
E       'http://example.org/SOMEPAGE/ITEM/12.HTML'
E       'http://EXAMPLE.ORG/SOMEPAGE/ITEM/12.HTML'
E
E       - ['http://example.org/SOMEPAGE/ITEM/12.HTML',
E       ?          ^^^^^^^ ^^^
E
E       + ['http://EXAMPLE.ORG/SOMEPAGE/ITEM/12.HTML',
E       ?          ^^^^^^^ ^^^
E
E       -  'http://example.org/ABOUT.HTML',
E       -  'http://example.org/NOFOLLOW.HTML']
E       +  'http://EXAMPLE.ORG/ABOUT.HTML',
E       +  'http://EXAMPLE.ORG/NOFOLLOW.HTML']
```
