From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-interpreter: init at 0.1.2
Date: Mon, 11 Sep 2023 12:49:23 +0000
Message-ID: <254431.c1713813147@nixpkgs.nixlore.dev>
In-Reply-To: <254431@nixpkgs.nixlore.dev>
References: <254431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254431#issuecomment-1713813147
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `open-interpreter` work as expected?
It seems to crash in my environment.
```
A new version is available. Please run 'pip install --upgrade open-interpreter'.

▌ Model set to GPT-4

Open Interpreter will require approval before running code. Use interpreter -y to bypass this.

Press CTRL-C to exit.

> test


Traceback (most recent call last):
  File "/nix/store/f0fcikqz9nac8vbrr37l1lgqrr2hjk8i-open-interpreter-0.1.2/bin/.interpreter-wrapped", line 9, in <module>
    sys.exit(cli())
  File "/nix/store/f0fcikqz9nac8vbrr37l1lgqrr2hjk8i-open-interpreter-0.1.2/lib/python3.10/site-packages/interpreter/interpreter.py", line 131, in cli
    cli(self)
  File "/nix/store/f0fcikqz9nac8vbrr37l1lgqrr2hjk8i-open-interpreter-0.1.2/lib/python3.10/site-packages/interpreter/cli.py", line 207, in cli
    interpreter.chat()
  File "/nix/store/f0fcikqz9nac8vbrr37l1lgqrr2hjk8i-open-interpreter-0.1.2/lib/python3.10/site-packages/interpreter/interpreter.py", line 287, in chat
    self.respond()
  File "/nix/store/f0fcikqz9nac8vbrr37l1lgqrr2hjk8i-open-interpreter-0.1.2/lib/python3.10/site-packages/interpreter/interpreter.py", line 722, in respond
    if chunk["choices"][0]["finish_reason"] or llama_function_call_finished:
KeyError: 'finish_reason'
```
