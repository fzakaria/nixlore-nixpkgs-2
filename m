From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioimaplib: 0.7.18 -> 0.8.0
Date: Thu, 15 Apr 2021 20:03:49 +0000
Message-ID: <119538.r637082230@nixpkgs.nixlore.dev>
In-Reply-To: <119538@nixpkgs.nixlore.dev>
References: <119538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119538#pullrequestreview-637082230
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/119538#issuecomment-820693619)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
>>> import asyncio
>>> from aioimaplib import aioimaplib
>>> async def check_mailbox(host, user, password):
...     imap_client = aioimaplib.IMAP4_SSL(host=host)
...     await imap_client.wait_hello_from_server()
...     await imap_client.login(user, password)
...     res, data = await imap_client.select()
...     print('there is %s messages INBOX' % data[0])
...     await imap_client.logout()
... 
>>> if __name__ == '__main__':
...     loop = asyncio.get_event_loop()
...     loop.run_until_complete(check_mailbox('mail.fabian-affolter.ch', 'user', 'pass'))
... 
Task exception was never retrieved
[...]
aioimaplib.aioimaplib.Abort: command SELECT illegal in state NONAUTH
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
