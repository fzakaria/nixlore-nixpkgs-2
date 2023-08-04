From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script breaks bind mounted files
Date: Fri, 04 Aug 2023 15:49:04 +0000
Message-ID: <247065.c1665827206@nixpkgs.nixlore.dev>
In-Reply-To: <247065@nixpkgs.nixlore.dev>
References: <247065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247065#issuecomment-1665827206
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue here is that the activation script creates new files instead of replacing the contents of existing files, making a new inode, and so the file that is bind mouted inside the fhsenv no longer "exists"

Example of changing inode
<pre>
`

$ stat /etc/group
  File: /etc/group
  Size: 981       	Blocks: 8          IO Block: 4096   regular file
Device: 0,34	Inode: 187963323   Links: 1
Access: (0644/-rw-r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2023-08-04 12:34:38.540403715 -0300
Modify: 2023-08-04 12:34:38.540403715 -0300
Change: 2023-08-04 12:34:38.540403715 -0300
 Birth: 2023-08-04 12:34:38.540403715 -0300

$ sudo /run/current-system/activate
setting up /etc...

$ stat /etc/group
  File: /etc/group
  Size: 981       	Blocks: 8          IO Block: 4096   regular file
Device: 0,34	Inode: 187963495   Links: 1
Access: (0644/-rw-r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2023-08-04 12:45:08.785164823 -0300
Modify: 2023-08-04 12:45:08.785164823 -0300
Change: 2023-08-04 12:45:08.785164823 -0300
 Birth: 2023-08-04 12:45:08.785164823 -0300

`
</pre>
