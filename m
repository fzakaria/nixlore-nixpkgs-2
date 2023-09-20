From: "techninja1008" <techninja1008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: allow systemd units to access /tmp/paperless
Date: Wed, 20 Sep 2023 18:45:47 +0000
Message-ID: <256323.c1728258479@nixpkgs.nixlore.dev>
In-Reply-To: <256323@nixpkgs.nixlore.dev>
References: <256323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256323#issuecomment-1728258479
X-GitHub-Login: techninja1008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just reverted to using the module as released currently and am unable to replicate the issue again!

I was receiving errors from the task queue similar to the following for emails:
```
Sep 19 18:03:33 <hostname redacted> celery[18921]: documents.consumer.ConsumerError: <email subject redacted>.eml: Cannot consume /tmp/paperless/paperless-mail-iuebddkq.eml: File not found.
```
And errors similar to the following when trying to upload PDFs to the web interface or POST them via API:
```
Sep 19 19:14:33 <hostname redacted> celery[22457]: documents.consumer.ConsumerError: <filename redacted>.pdf: Cannot consume /tmp/paperless/tmp09j8d4lw/<filename redacted>.pdf: File not found.
```
