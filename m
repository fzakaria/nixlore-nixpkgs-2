From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-documentserver: init at 7.1.1-23; nixos/onlyoffice: init
Date: Mon, 18 Jul 2022 16:27:31 +0000
Message-ID: <181258.c1187709727@nixpkgs.nixlore.dev>
In-Reply-To: <181258@nixpkgs.nixlore.dev>
References: <181258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181258#issuecomment-1187709727
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to setup my OnlyOffice on Nextcloud, `nginx` on the server side gives me following error:
```
Jul 18 16:25:43 piproxy nginx[596334]: 2022/07/18 16:25:43 [error] 596334#596334: *25 open() "/var/lib/onlyoffice/documentserver/App_Data/cache/files/conv_check_252474851_docx/output.docx" failed (13: Permission denied), client: 127.0.0.1, server: office.example.org, request: "GET /cache/files/conv_check_252474851_docx/output.docx/check_252474851.docx?md5=UPRNt9WByKZVFdaqMXfpqw&expires=1658162444&filename=check_252474851.docx HTTP/1.1", host: "office.example.org"
```

Whereas the file seems to exist
```
namei -l /var/lib/onlyoffice/documentserver/App_Data/cache/files/conv_check_252474851_docx/output.docx
f: /var/lib/onlyoffice/documentserver/App_Data/cache/files/conv_check_252474851_docx/output.docx
drwxr-xr-x root       root       /
drwxr-xr-x root       root       var
drwxr-xr-x root       root       lib
drwxr-xr-x onlyoffice onlyoffice onlyoffice
drwx------ onlyoffice onlyoffice documentserver
drwxr-xr-x onlyoffice onlyoffice App_Data
drwxr-xr-x onlyoffice onlyoffice cache
drwxr-xr-x onlyoffice onlyoffice files
drwxr-xr-x onlyoffice onlyoffice conv_check_252474851_docx
-rw-r--r-- onlyoffice onlyoffice output.docx
```

user `onlyoffice` is able to access file, user `nginx` is not allowed. Maybe accessing this path is also forbidden with restricted systemd settings for the nginx service?
