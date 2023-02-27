From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.notifications-android-tv: init at 1.0.0
Date: Mon, 27 Feb 2023 09:03:31 +0000
Message-ID: <217684.r1315152853@nixpkgs.nixlore.dev>
In-Reply-To: <217684@nixpkgs.nixlore.dev>
References: <217684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217684#pullrequestreview-1315152853
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/217684#issuecomment-1445909788)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-217684/results/python311Packages.notifications-android-tv/lib/python3.11/site-packages]$ python
Python 3.10.10 (main, Feb  7 2023, 12:19:31) [GCC 12.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import asyncio
>>> import notifications_android_tv 
>>> async def main():                                                                                                                                                                                                                        
...     notifier = notifications_android_tv.Notifications("192.168.1.205")                                                                                                                                                                   
...     await notifier.async_connect()                                                                                                                                                                                                      
...     await notifier.async_send("Test message")
... 
>>> if __name__ == "__main__":
...     asyncio.run(main()) 
```

Looks good to me.

Home Assistant is pinning [notifications-android-tv==0.1.5](https://github.com/home-assistant/core/blob/dev/requirements_all.txt#L1215-L1216). This means that the dependency needs an override.
