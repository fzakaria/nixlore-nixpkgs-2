From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.eliot: init at 1.12.0
Date: Thu, 18 Jun 2020 17:02:06 +0000
Message-ID: <91049.r433479199@nixpkgs.nixlore.dev>
In-Reply-To: <91049@nixpkgs.nixlore.dev>
References: <91049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91049#pullrequestreview-433479199
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm
```
>>> eliot.to_file(sys.stdout)
{"action_status": "started", "timestamp": 1592499601.585768, "task_uuid": "9844c459-f723-480c-8a47-22c5a5347ff5", "action_type": "", "task_level": [1]}
{"action_status": "started", "timestamp": 1592499616.634578, "task_uuid": "c995b315-6828-49c5-ad58-edc9b719090e", "action_type": "", "task_level": [1]}
{"exception": "builtins.NameError", "reason": "name 'Hello' is not defined", "action_status": "failed", "timestamp": 1592499616.6350558, "task_uuid": "c995b315-6828-49c5-ad58-edc9b719090e", "action_type": "", "task_level": [2]}
>>> with eliot.start_task():
...     print("hello")
...     raise Hello()
...
{"action_status": "started", "timestamp": 1592499705.849607, "task_uuid": "9d3bd3e5-d167-4f5d-9b2a-b9a0c75ab835", "action_type": "", "task_level": [1]}
hello
{"exception": "builtins.NameError", "reason": "name 'Hello' is not defined", "action_status": "failed", "timestamp": 1592499705.849977, "task_uuid": "9d3bd3e5-d167-4f5d-9b2a-b9a0c75ab835", "action_type": "", "task_level": [2]}
Traceback (most recent call last):
  File "<stdin>", line 3, in <module>
NameError: name 'Hello' is not defined
```

Reviewed-by: grahamc <grahamc@users.noreply.github.com>
