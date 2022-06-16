From: "winny-" <winny-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: 2.7.4 -> 2.8.0 WIP
Date: Thu, 16 Jun 2022 14:52:32 +0000
Message-ID: <170930.c1157752559@nixpkgs.nixlore.dev>
In-Reply-To: <170930@nixpkgs.nixlore.dev>
References: <170930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170930#issuecomment-1157752559
X-GitHub-Login: winny-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a hacky patch to restore most of nut-scanner's functionality:

```patch
--- a/common/common.c	2022-06-16 08:58:47.492243892 -0500
+++ b/common/common.c	2022-06-16 08:59:18.254549802 -0500
@@ -1044,36 +1044,10 @@
 
 char * get_libname(const char* base_libname)
 {
-	DIR *dp;
-	struct dirent *dirp;
-	int index = 0;
-	char *libname_path = NULL;
-	char current_test_path[LARGEBUF];
-	size_t base_libname_length = strlen(base_libname);
-
-	for(index = 0 ; (search_paths[index] != NULL) && (libname_path == NULL) ; index++)
-	{
-		memset(current_test_path, 0, LARGEBUF);
-
-		if ((dp = opendir(search_paths[index])) == NULL)
-			continue;
-
-		upsdebugx(2,"Looking for lib %s in directory #%d : %s", base_libname, index, search_paths[index]);
-		while ((dirp = readdir(dp)) != NULL)
-		{
-			upsdebugx(5,"Comparing lib %s with dirpath %s", base_libname, dirp->d_name);
-			int compres = strncmp(dirp->d_name, base_libname, base_libname_length);
-			if(compres == 0) {
-				snprintf(current_test_path, LARGEBUF, "%s/%s", search_paths[index], dirp->d_name);
-				libname_path = realpath(current_test_path, NULL);
-				upsdebugx(2,"Candidate path for lib %s is %s (realpath %s)", base_libname, current_test_path, (libname_path!=NULL)?libname_path:"NULL");
-				if (libname_path != NULL)
-					break;
-			}
-		}
-		closedir(dp);
-	}
-
-	upsdebugx(1,"Looking for lib %s, found %s", base_libname, (libname_path!=NULL)?libname_path:"NULL");
-	return libname_path;
+       char *s = NULL;
+       if (!strcmp(base_libname, "libusb-0.1.so")) {
+          return NULL;
+       }
+       s = malloc(strlen(base_libname)+1);
+       return strcpy(s, base_libname);
 }
```

snmp isn't working yet, I wonder if the `wrapProgram` needs a reference to the snmp library?

Proof:

```
[root@stargate:~]# nut-scanner -a
Cannot load SNMP library (libnetsnmp.so) : file not found. SNMP search disabled.
OLDNUT
USB
XML
AVAHI
IPMI
EATON_SERIAL
```
