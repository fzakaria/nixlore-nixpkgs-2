From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: After upgrading from 20.03 to 20.09, mysql no longer starts
Date: Sat, 10 Oct 2020 20:03:10 +0000
Message-ID: <100177.c706603949@nixpkgs.nixlore.dev>
In-Reply-To: <100177@nixpkgs.nixlore.dev>
References: <100177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100177#issuecomment-706603949
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jeremypenner thanks for your report. I'm hoping you can help me with some wording. You aren't the first person to run into this issue and I fear you won't be the last.

From the `20.09` release notes:
> A dedicated non <literal>root</literal>
      super user account is required for operation. This means users with an existing MySQL or MariaDB database server are required to run the following SQL statements
      as a super admin user before upgrading:
```
CREATE USER IF NOT EXISTS 'mysql'@'localhost' identified with unix_socket;
GRANT ALL PRIVILEGES ON *.* TO 'mysql'@'localhost' WITH GRANT OPTION;
```
https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2009.xml#L129-L139

Can you please suggest some better wording to emphasize that **no matter what** if you run `mysql` and are upgrading to `20.09` you **have to** run the above statements **before** upgrading?
