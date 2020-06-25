From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: init at 1.0.0b12
Date: Thu, 25 Jun 2020 22:35:57 +0000
Message-ID: <91448.c649851782@nixpkgs.nixlore.dev>
In-Reply-To: <91448@nixpkgs.nixlore.dev>
References: <91448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91448#issuecomment-649851782
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer It's meant as both. It's normally used as an application:

```bash
python -m debugpy --listen localhost:5678 myfile.py
````
but you can also start a server by using it as a library:
```python
import debugpy
debugpy.listen(5678)
debugpy.wait_for_client()  # blocks execution until client is attached
```

However, it doesn't create a bin wrapper, it must be started with `python -m`.
