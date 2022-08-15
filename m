From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Mon, 15 Aug 2022 15:52:17 +0000
Message-ID: <161805.c1215216728@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1215216728
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, kind of. Try creating a bucket, a user and this policy (all three named `outline`):

```json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "s3:*"
            ],
            "Resource": [
                "arn:aws:s3:::outline",
                "arn:aws:s3:::outline/*"
            ]
        }
    ]
}
```

And assign the policy to the user. I also needed to set this because that seems to be Minio's default region:

```nix
{
  services.outline.storage.region = "us-east-1";
}
```

I *think* that should have been it…
