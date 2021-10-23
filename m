From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GLFW_CURSOR_DISABLED does not hide cursor on X11
Date: Sat, 23 Oct 2021 08:02:11 +0000
Message-ID: <142583.c950113786@nixpkgs.nixlore.dev>
In-Reply-To: <142583@nixpkgs.nixlore.dev>
References: <142583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142583#issuecomment-950113786
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I could.  It seems that it's not due to how GLFW is built by nix but how dynamic libraries are looked up at runtime.  Since the handmade executable only works with `stream-run` I made the wrong assumption: the one linked against nixpkgs' GLFW also work correctly.  For the ease of reproducibility this is the program for producing the straces:
```c
#include <GLFW/glfw3.h>

int main(void)
{
	if (!glfwInit())
		return -1;
	GLFWwindow* window = glfwCreateWindow(640, 480, "142583", NULL, NULL);
	if (!window) {
		glfwTerminate();
		return -1;
	}

	glfwMakeContextCurrent(window);
	glfwSetInputMode(window, GLFW_CURSOR, GLFW_CURSOR_DISABLED);

	glfwTerminate();
	return 0;
}
```
I'm not sure if this is the cause but something is definitely wrong:
```console
$ strace ./a.out 2>&1 | grep cursor
openat(AT_FDCWD, "/nix/store/3drz007zp3w7bksw73rnv1xry1pa1js1-libX11-1.7.2/lib/libXcursor.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib/libXcursor.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib/libXcursor.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
$ steam-run strace ./a.out 2>&1 | grep cursor
openat(AT_FDCWD, "/run/opengl-driver/lib/libXcursor.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver-32/lib/libXcursor.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/usr/lib/libXcursor.so.1", O_RDONLY|O_CLOEXEC) = 4
```
