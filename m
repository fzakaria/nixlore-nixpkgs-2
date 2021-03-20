From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.luftdaten: 0.6.4 -> 0.6.5
Date: Sat, 20 Mar 2021 13:43:18 +0000
Message-ID: <116620.r616913561@nixpkgs.nixlore.dev>
In-Reply-To: <116620@nixpkgs.nixlore.dev>
References: <116620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116620#pullrequestreview-616913561
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116620#issuecomment-803319081)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116620/results/python38Packages.luftdaten/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import luftdaten, aiohttp, asyncio
>>> async def main():
...     async with aiohttp.ClientSession() as session:
...         data = luftdaten.Luftdaten(155, loop, session)
...         await data.get_data()
...         print(data.values)
... 
>>> loop = asyncio.get_event_loop()
>>> loop.run_until_complete(main())
{}
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
