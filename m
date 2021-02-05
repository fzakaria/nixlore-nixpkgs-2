From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Java diagnostic tools (visualvm, jmap) do not work with some applications
Date: Fri, 05 Feb 2021 11:25:29 +0000
Message-ID: <112012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112012
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Java has some diagnostic tools to inspect a running JVM, such as jmap and visualvm.

These work fine for very simple applications. For example the following minimal Java `Main.java` application:
```
public class Main {
	public static void main(String[] argv) throws Exception {
		System.out.println("hi");
		java.lang.Thread.sleep(20000);
		System.out.println("bye");
	}
}
```
You can `javac Main.java; java Main` and then `jmap -histo <PID>` to view the objects on the heap.

**To Reproduce**

However, the same is not true for this (still pretty minimal) `Main.scala` Scala application:
```
object Main extends App {
  println("Hi!");
  Thread.sleep(20000)
  println("Bye!");
}
```
doing `scala Main.scala` and then `jmap -histo <PID>` makes the scala application spew some stack dumps, and jmap just times out. Also when using the longer-form "scalac Main.scala; java -cp .:scala-library.jar Main" the same problem appears.

This is not specific to scala: it for example also happens for IntelliJ IDEA.

This is a run-time problem, not a compile-time problem: the same jars (compiled and problematic on NixOS) work fine on Ubuntu. Vice-versa, jars compiled and working on Ubuntu show the same problem on NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112012
